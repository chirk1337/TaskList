

import UIKit
import SnapKit


class TaskListViewController: UIViewController {
    
    let tableView = UITableView()
    
    let tasks: [Tasks] = [Tasks(description: "купить молоко"),
                          Tasks(description: "выгулять собаку"),
                          Tasks(description: "помыть машину")]
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        setupTableView()
        setupUI()
    }
    
    private func setupTableView() {
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(TaskListViewCell.self, forCellReuseIdentifier: TaskListViewCell.reuseIdentifier)
    }
    
    private func setupUI() {
        view.addSubview(tableView)
        
        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

}

extension TaskListViewController:UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: TaskListViewCell.reuseIdentifier, for: indexPath) as? TaskListViewCell else { return UITableViewCell()}
        
        cell.configure(tasks[indexPath.row])
        
        return cell
    }
    
    
}
extension TaskListViewController:UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let selectedTask = tasks[indexPath.row]
        
        let alert = UIAlertController(
            title: "Ваша задача",
            message: selectedTask.description,
            preferredStyle: .alert)
        let okAction = UIAlertAction(title: "ОК", style: .destructive, handler: nil)
        alert.addAction(okAction)
        present(alert, animated: true, completion: nil)
    }
}
